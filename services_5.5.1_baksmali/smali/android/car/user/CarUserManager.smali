.class public final Landroid/car/user/CarUserManager;
.super Landroid/car/CarManagerBase;
.source "CarUserManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/user/CarUserManager$UserSwitchUiCallback;,
        Landroid/car/user/CarUserManager$UserLifecycleListener;,
        Landroid/car/user/CarUserManager$UserLifecycleEvent;,
        Landroid/car/user/CarUserManager$LifecycleResultReceiver;,
        Landroid/car/user/CarUserManager$UserSwitchUiCallbackReceiver;,
        Landroid/car/user/CarUserManager$UserLifecycleEventType;
    }
.end annotation


# static fields
.field public static final BUNDLE_PARAM_ACTION:Ljava/lang/String; = "action"

.field public static final BUNDLE_PARAM_PREVIOUS_USER_ID:Ljava/lang/String; = "previous_user"

.field private static final DBG:Z = false

.field private static final HAL_TIMEOUT_MS:I

.field private static final TAG:Ljava/lang/String;

.field public static final USER_LIFECYCLE_EVENT_TYPE_STARTING:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final USER_LIFECYCLE_EVENT_TYPE_STOPPED:I = 0x6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final USER_LIFECYCLE_EVENT_TYPE_STOPPING:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final USER_LIFECYCLE_EVENT_TYPE_SWITCHING:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final USER_LIFECYCLE_EVENT_TYPE_UNLOCKED:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final USER_LIFECYCLE_EVENT_TYPE_UNLOCKING:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field


# instance fields
.field private mListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/car/user/CarUserManager$UserLifecycleListener;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;

.field private final mService:Landroid/car/ICarUserService;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 74
    const-class v0, Landroid/car/user/CarUserManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/user/CarUserManager;->TAG:Ljava/lang/String;

    .line 75
    invoke-static {}, Landroid/sysprop/CarProperties;->user_hal_timeout()Ljava/util/Optional;

    move-result-object v0

    const/16 v1, 0x1388

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Landroid/car/user/CarUserManager;->HAL_TIMEOUT_MS:I

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/car/ICarUserService;Landroid/os/UserManager;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/car/ICarUserService;
    .param p3, "userManager"    # Landroid/os/UserManager;

    .line 198
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 173
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/user/CarUserManager;->mLock:Ljava/lang/Object;

    .line 199
    iput-object p2, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    .line 200
    iput-object p3, p0, Landroid/car/user/CarUserManager;->mUserManager:Landroid/os/UserManager;

    .line 201
    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 189
    invoke-static {p2}, Landroid/car/ICarUserService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarUserService;

    move-result-object v0

    invoke-virtual {p1}, Landroid/car/Car;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Landroid/car/user/CarUserManager;-><init>(Landroid/car/Car;Landroid/car/ICarUserService;Landroid/os/UserManager;)V

    .line 190
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 72
    sget-object v0, Landroid/car/user/CarUserManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Landroid/car/user/CarUserManager;Landroid/content/pm/UserInfo;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/user/CarUserManager;
    .param p1, "x1"    # Landroid/content/pm/UserInfo;

    .line 72
    invoke-direct {p0, p1}, Landroid/car/user/CarUserManager;->onGuestCreated(Landroid/content/pm/UserInfo;)V

    return-void
.end method

.method static synthetic access$300(Landroid/car/user/CarUserManager;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/user/CarUserManager;

    .line 72
    iget-object v0, p0, Landroid/car/user/CarUserManager;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$400(Landroid/car/user/CarUserManager;)Landroid/util/ArrayMap;
    .locals 1
    .param p0, "x0"    # Landroid/car/user/CarUserManager;

    .line 72
    iget-object v0, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    return-object v0
.end method

.method private isHeadlessSystemUser(I)Z
    .locals 1
    .param p1, "targetUserId"    # I

    .line 655
    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/UserManager;->isHeadlessSystemUserMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static synthetic lambda$addListener$0(Landroid/car/user/CarUserManager$UserLifecycleListener;)Ljava/lang/String;
    .locals 1
    .param p0, "l"    # Landroid/car/user/CarUserManager$UserLifecycleListener;

    .line 375
    invoke-static {p0}, Lcom/android/internal/util/FunctionalUtils;->getLambdaName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static lifecycleEventTypeToString(I)Ljava/lang/String;
    .locals 2
    .param p0, "type"    # I

    .line 600
    packed-switch p0, :pswitch_data_0

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 612
    :pswitch_0
    const-string v0, "STOPPED"

    return-object v0

    .line 610
    :pswitch_1
    const-string v0, "STOPPING"

    return-object v0

    .line 608
    :pswitch_2
    const-string v0, "UNLOCKED"

    return-object v0

    .line 606
    :pswitch_3
    const-string v0, "UNLOCKING"

    return-object v0

    .line 604
    :pswitch_4
    const-string v0, "SWITCHING"

    return-object v0

    .line 602
    :pswitch_5
    const-string v0, "STARTING"

    return-object v0

    nop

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

.method private newSwitchResuiltForFailure(I)Lcom/android/internal/infra/AndroidFuture;
    .locals 3
    .param p1, "status"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserSwitchResult;",
            ">;"
        }
    .end annotation

    .line 241
    new-instance v0, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v0}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    .line 242
    .local v0, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    new-instance v1, Landroid/car/user/UserSwitchResult;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Landroid/car/user/UserSwitchResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    .line 243
    return-object v0
.end method

.method private onGuestCreated(Landroid/content/pm/UserInfo;)V
    .locals 4
    .param p1, "user"    # Landroid/content/pm/UserInfo;

    .line 311
    invoke-virtual {p0}, Landroid/car/user/CarUserManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    const-string/jumbo v2, "skip_first_use_hints"

    const-string v3, "1"

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 313
    return-void
.end method

.method private static safeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .line 662
    if-nez p0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_chars"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public addListener(Ljava/util/concurrent/Executor;Landroid/car/user/CarUserManager$UserLifecycleListener;)V
    .locals 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/car/user/CarUserManager$UserLifecycleListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 349
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 350
    const-string/jumbo v0, "listener cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 352
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    .line 353
    .local v0, "uid":I
    iget-object v1, p0, Landroid/car/user/CarUserManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 354
    :try_start_0
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v3

    :goto_1
    const-string v4, "already called for this listener"

    invoke-static {v2, v4}, Lcom/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 356
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;

    if-nez v2, :cond_2

    .line 357
    new-instance v2, Landroid/car/user/CarUserManager$LifecycleResultReceiver;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, Landroid/car/user/CarUserManager$LifecycleResultReceiver;-><init>(Landroid/car/user/CarUserManager;Landroid/car/user/CarUserManager$1;)V

    iput-object v2, p0, Landroid/car/user/CarUserManager;->mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    const v2, 0x24a9b

    :try_start_1
    invoke-static {v2, v0}, Landroid/util/EventLog;->writeEvent(II)I

    .line 361
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    iget-object v4, p0, Landroid/car/user/CarUserManager;->mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;

    invoke-interface {v2, v4}, Landroid/car/ICarUserService;->setLifecycleListenerForUid(Lcom/android/internal/os/IResultReceiver;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 364
    goto :goto_2

    .line 362
    :catch_0
    move-exception v2

    .line 363
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {p0, v2}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 369
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_2
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    if-nez v2, :cond_3

    .line 370
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2, v3}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    .line 379
    :cond_3
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    monitor-exit v1

    .line 381
    return-void

    .line 380
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method

.method public createGuest(Ljava/lang/String;)Lcom/android/internal/infra/AndroidFuture;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserCreationResult;",
            ">;"
        }
    .end annotation

    .line 294
    const-string v0, "android.os.usertype.full.GUEST"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/car/user/CarUserManager;->createUser(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v0

    return-object v0
.end method

.method public createUser(Ljava/lang/String;I)Lcom/android/internal/infra/AndroidFuture;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserCreationResult;",
            ">;"
        }
    .end annotation

    .line 306
    const-string v0, "android.os.usertype.full.SECONDARY"

    invoke-virtual {p0, p1, v0, p2}, Landroid/car/user/CarUserManager;->createUser(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v0

    return-object v0
.end method

.method public createUser(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/internal/infra/AndroidFuture;
    .locals 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userType"    # Ljava/lang/String;
    .param p3, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserCreationResult;",
            ">;"
        }
    .end annotation

    .line 255
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    .line 257
    .local v0, "uid":I
    const/4 v1, 0x4

    :try_start_0
    new-instance v2, Landroid/car/user/CarUserManager$2;

    invoke-direct {v2, p0, v0, p2, p3}, Landroid/car/user/CarUserManager$2;-><init>(Landroid/car/user/CarUserManager;ILjava/lang/String;I)V

    .line 274
    .local v2, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    const v3, 0x24aa4

    new-array v4, v1, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    .line 275
    invoke-static {p1}, Landroid/car/user/CarUserManager;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    aput-object p2, v4, v5

    const/4 v5, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    .line 274
    invoke-static {v3, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 276
    iget-object v3, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    sget v7, Landroid/car/user/CarUserManager;->HAL_TIMEOUT_MS:I

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v8, v2

    invoke-interface/range {v3 .. v8}, Landroid/car/ICarUserService;->createUser(Ljava/lang/String;Ljava/lang/String;IILcom/android/internal/infra/AndroidFuture;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 277
    return-object v2

    .line 278
    .end local v2    # "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    :catch_0
    move-exception v2

    .line 279
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v3}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    .line 280
    .local v3, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    new-instance v4, Landroid/car/user/UserCreationResult;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5, v5}, Landroid/car/user/UserCreationResult;-><init>(ILandroid/content/pm/UserInfo;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    .line 282
    invoke-virtual {p0, v2, v3}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/infra/AndroidFuture;

    return-object v1
.end method

.method public varargs getUserIdentificationAssociation([I)Landroid/car/user/UserIdentificationAssociationResponse;
    .locals 4
    .param p1, "types"    # [I

    .line 446
    invoke-static {p1}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "must have at least one type"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 447
    const v0, 0x24aa0

    array-length v1, p1

    invoke-static {v0, v1}, Landroid/util/EventLog;->writeEvent(II)I

    .line 449
    :try_start_0
    iget-object v0, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    .line 450
    invoke-interface {v0, p1}, Landroid/car/ICarUserService;->getUserIdentificationAssociation([I)Landroid/car/user/UserIdentificationAssociationResponse;

    move-result-object v0

    .line 451
    .local v0, "response":Landroid/car/user/UserIdentificationAssociationResponse;
    if-eqz v0, :cond_1

    .line 452
    invoke-virtual {v0}, Landroid/car/user/UserIdentificationAssociationResponse;->getValues()[I

    move-result-object v1

    .line 453
    .local v1, "values":[I
    const v2, 0x24aa1

    .line 454
    if-eqz v1, :cond_0

    array-length v3, v1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 453
    :goto_0
    invoke-static {v2, v3}, Landroid/util/EventLog;->writeEvent(II)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 456
    .end local v1    # "values":[I
    :cond_1
    return-object v0

    .line 457
    .end local v0    # "response":Landroid/car/user/UserIdentificationAssociationResponse;
    :catch_0
    move-exception v0

    .line 458
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/user/UserIdentificationAssociationResponse;

    return-object v1
.end method

.method public isUserHalUserAssociationSupported()Z
    .locals 2

    .line 431
    :try_start_0
    iget-object v0, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0}, Landroid/car/ICarUserService;->isUserHalUserAssociationSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 432
    :catch_0
    move-exception v0

    .line 433
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isValidUser(I)Z
    .locals 5
    .param p1, "userId"    # I

    .line 641
    iget-object v0, p0, Landroid/car/user/CarUserManager;->mUserManager:Landroid/os/UserManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUsers(Z)Ljava/util/List;

    move-result-object v0

    .line 642
    .local v0, "allUsers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 643
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/UserInfo;

    .line 644
    .local v3, "user":Landroid/content/pm/UserInfo;
    iget v4, v3, Landroid/content/pm/UserInfo;->id:I

    if-ne v4, p1, :cond_1

    if-nez p1, :cond_0

    .line 645
    invoke-static {}, Landroid/os/UserManager;->isHeadlessSystemUserMode()Z

    move-result v4

    if-nez v4, :cond_1

    .line 646
    :cond_0
    return v1

    .line 642
    .end local v3    # "user":Landroid/content/pm/UserInfo;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 649
    .end local v2    # "i":I
    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method newExperimentalCarUserManager()Landroid/car/user/ExperimentalCarUserManager;
    .locals 3

    .line 623
    new-instance v0, Landroid/car/user/ExperimentalCarUserManager;

    iget-object v1, p0, Landroid/car/user/CarUserManager;->mCar:Landroid/car/Car;

    iget-object v2, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-direct {v0, v1, v2}, Landroid/car/user/ExperimentalCarUserManager;-><init>(Landroid/car/Car;Landroid/car/ICarUserService;)V

    return-object v0
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 593
    return-void
.end method

.method public removeListener(Landroid/car/user/CarUserManager$UserLifecycleListener;)V
    .locals 4
    .param p1, "listener"    # Landroid/car/user/CarUserManager$UserLifecycleListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 394
    const-string/jumbo v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 396
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    .line 397
    .local v0, "uid":I
    iget-object v1, p0, Landroid/car/user/CarUserManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 398
    :try_start_0
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    if-eqz v2, :cond_0

    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string/jumbo v3, "not called for this listener yet"

    invoke-static {v2, v3}, Lcom/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 400
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 404
    monitor-exit v1

    return-void

    .line 406
    :cond_1
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/car/user/CarUserManager;->mListeners:Landroid/util/ArrayMap;

    .line 408
    iget-object v3, p0, Landroid/car/user/CarUserManager;->mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;

    if-nez v3, :cond_2

    .line 409
    sget-object v2, Landroid/car/user/CarUserManager;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "removeListener(): receiver already null"

    invoke-static {v2, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    monitor-exit v1

    return-void

    .line 413
    :cond_2
    const v3, 0x24a9c

    invoke-static {v3, v0}, Landroid/util/EventLog;->writeEvent(II)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 416
    :try_start_1
    iget-object v3, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v3}, Landroid/car/ICarUserService;->resetLifecycleListenerForUid()V

    .line 417
    iput-object v2, p0, Landroid/car/user/CarUserManager;->mReceiver:Landroid/car/user/CarUserManager$LifecycleResultReceiver;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 420
    goto :goto_1

    .line 418
    :catch_0
    move-exception v2

    .line 419
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {p0, v2}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 421
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    monitor-exit v1

    .line 422
    return-void

    .line 421
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method

.method public removeUser(I)Landroid/car/user/UserRemovalResult;
    .locals 10
    .param p1, "userId"    # I

    .line 322
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    .line 323
    .local v0, "uid":I
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const v3, 0x24aa6

    invoke-static {v3, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 324
    const/4 v2, 0x4

    .line 333
    .local v2, "status":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 326
    const v6, 0x24aa7

    :try_start_0
    iget-object v7, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v7, p1}, Landroid/car/ICarUserService;->removeUser(I)Landroid/car/user/UserRemovalResult;

    move-result-object v7

    .line 327
    .local v7, "result":Landroid/car/user/UserRemovalResult;
    invoke-virtual {v7}, Landroid/car/user/UserRemovalResult;->getStatus()I

    move-result v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, v3

    .line 328
    nop

    .line 333
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v5

    invoke-static {v6, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 328
    return-object v7

    .line 333
    .end local v7    # "result":Landroid/car/user/UserRemovalResult;
    :catchall_0
    move-exception v7

    goto :goto_0

    .line 329
    :catch_0
    move-exception v7

    .line 330
    .local v7, "e":Landroid/os/RemoteException;
    :try_start_1
    new-instance v8, Landroid/car/user/UserRemovalResult;

    const/4 v9, 0x4

    invoke-direct {v8, v9}, Landroid/car/user/UserRemovalResult;-><init>(I)V

    invoke-virtual {p0, v7, v8}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/car/user/UserRemovalResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 333
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v1, v4

    aput-object v3, v1, v5

    invoke-static {v6, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 330
    return-object v8

    .line 333
    .end local v7    # "e":Landroid/os/RemoteException;
    :goto_0
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v3, v1, v5

    invoke-static {v6, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 334
    throw v7
.end method

.method public setUserIdentificationAssociation([I[I)Lcom/android/internal/infra/AndroidFuture;
    .locals 4
    .param p1, "types"    # [I
    .param p2, "values"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserIdentificationAssociationResponse;",
            ">;"
        }
    .end annotation

    .line 471
    invoke-static {p1}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "must have at least one type"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 472
    invoke-static {p2}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "must have at least one value"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 473
    array-length v0, p1

    array-length v1, p2

    if-ne v0, v1, :cond_1

    .line 478
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    .line 479
    .local v0, "loggedValues":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 480
    mul-int/lit8 v2, v1, 0x2

    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    .line 481
    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v3, p2, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    .line 479
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 483
    .end local v1    # "i":I
    :cond_0
    const v1, 0x24aa2

    invoke-static {v1, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 486
    :try_start_0
    new-instance v1, Landroid/car/user/CarUserManager$3;

    invoke-direct {v1, p0, p1, p2}, Landroid/car/user/CarUserManager$3;-><init>(Landroid/car/user/CarUserManager;[I[I)V

    .line 509
    .local v1, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    sget v3, Landroid/car/user/CarUserManager;->HAL_TIMEOUT_MS:I

    invoke-interface {v2, v3, p1, p2, v1}, Landroid/car/ICarUserService;->setUserIdentificationAssociation(I[I[ILcom/android/internal/infra/AndroidFuture;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    return-object v1

    .line 511
    .end local v1    # "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    :catch_0
    move-exception v1

    .line 512
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v2}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    .line 513
    .local v2, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    invoke-static {}, Landroid/car/user/UserIdentificationAssociationResponse;->forFailure()Landroid/car/user/UserIdentificationAssociationResponse;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    .line 514
    invoke-virtual {p0, v1, v2}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/infra/AndroidFuture;

    return-object v3

    .line 474
    .end local v0    # "loggedValues":[Ljava/lang/Object;
    .end local v1    # "e":Landroid/os/RemoteException;
    .end local v2    # "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "types ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") and values ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") should have the same length"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setUserSwitchUiCallback(Landroid/car/user/CarUserManager$UserSwitchUiCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/user/CarUserManager$UserSwitchUiCallback;

    .line 525
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Null callback"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 526
    new-instance v0, Landroid/car/user/CarUserManager$UserSwitchUiCallbackReceiver;

    invoke-direct {v0, p0, p1}, Landroid/car/user/CarUserManager$UserSwitchUiCallbackReceiver;-><init>(Landroid/car/user/CarUserManager;Landroid/car/user/CarUserManager$UserSwitchUiCallback;)V

    .line 529
    .local v0, "userSwitchUiCallbackReceiver":Landroid/car/user/CarUserManager$UserSwitchUiCallbackReceiver;
    :try_start_0
    iget-object v1, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v1, v0}, Landroid/car/ICarUserService;->setUserSwitchUiCallback(Lcom/android/internal/os/IResultReceiver;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 532
    goto :goto_1

    .line 530
    :catch_0
    move-exception v1

    .line 531
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 533
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method public switchUser(I)Lcom/android/internal/infra/AndroidFuture;
    .locals 6
    .param p1, "targetUserId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserSwitchResult;",
            ">;"
        }
    .end annotation

    .line 210
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    .line 212
    .local v0, "uid":I
    iget-object v1, p0, Landroid/car/user/CarUserManager;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v1}, Landroid/os/UserManager;->getUserSwitchability()I

    move-result v1

    if-eqz v1, :cond_0

    .line 213
    const/16 v1, 0x68

    invoke-direct {p0, v1}, Landroid/car/user/CarUserManager;->newSwitchResuiltForFailure(I)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v1

    return-object v1

    .line 217
    :cond_0
    :try_start_0
    new-instance v1, Landroid/car/user/CarUserManager$1;

    invoke-direct {v1, p0, v0, p1}, Landroid/car/user/CarUserManager$1;-><init>(Landroid/car/user/CarUserManager;II)V

    .line 229
    .local v1, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    const v2, 0x24a9e

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 230
    iget-object v2, p0, Landroid/car/user/CarUserManager;->mService:Landroid/car/ICarUserService;

    sget v3, Landroid/car/user/CarUserManager;->HAL_TIMEOUT_MS:I

    invoke-interface {v2, p1, v3, v1}, Landroid/car/ICarUserService;->switchUser(IILcom/android/internal/infra/AndroidFuture;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    return-object v1

    .line 232
    .end local v1    # "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :catch_0
    move-exception v1

    .line 233
    .local v1, "e":Landroid/os/RemoteException;
    const/4 v2, 0x4

    .line 234
    invoke-direct {p0, v2}, Landroid/car/user/CarUserManager;->newSwitchResuiltForFailure(I)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v2

    .line 235
    .local v2, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    invoke-virtual {p0, v1, v2}, Landroid/car/user/CarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/infra/AndroidFuture;

    return-object v3
.end method
