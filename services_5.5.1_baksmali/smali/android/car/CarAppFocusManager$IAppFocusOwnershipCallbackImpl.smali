.class Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
.super Landroid/car/IAppFocusOwnershipCallback$Stub;
.source "CarAppFocusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/CarAppFocusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IAppFocusOwnershipCallbackImpl"
.end annotation


# instance fields
.field private final mAppTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mCallback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/CarAppFocusManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/car/CarAppFocusManager;Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/CarAppFocusManager;
    .param p2, "callback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    .line 383
    invoke-direct {p0}, Landroid/car/IAppFocusOwnershipCallback$Stub;-><init>()V

    .line 380
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mAppTypes:Ljava/util/Set;

    .line 384
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    .line 385
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mCallback:Ljava/lang/ref/WeakReference;

    .line 386
    return-void
.end method

.method synthetic constructor <init>(Landroid/car/CarAppFocusManager;Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;Landroid/car/CarAppFocusManager$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/CarAppFocusManager;
    .param p2, "x1"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    .param p3, "x2"    # Landroid/car/CarAppFocusManager$1;

    .line 376
    invoke-direct {p0, p1, p2}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;-><init>(Landroid/car/CarAppFocusManager;Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V

    return-void
.end method

.method static synthetic lambda$onAppFocusOwnershipGranted$1(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
    .locals 0
    .param p0, "callback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    .param p1, "appType"    # I

    .line 424
    invoke-interface {p0, p1}, Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipGranted(I)V

    .line 425
    return-void
.end method

.method static synthetic lambda$onAppFocusOwnershipLost$0(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
    .locals 0
    .param p0, "callback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    .param p1, "appType"    # I

    .line 412
    invoke-interface {p0, p1}, Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;->onAppFocusOwnershipLost(I)V

    .line 413
    return-void
.end method


# virtual methods
.method public addAppType(I)V
    .locals 2
    .param p1, "appType"    # I

    .line 389
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mAppTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 390
    return-void
.end method

.method public getAppTypes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 397
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mAppTypes:Ljava/util/Set;

    return-object v0
.end method

.method public hasAppTypes()Z
    .locals 1

    .line 401
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mAppTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onAppFocusOwnershipGranted(I)V
    .locals 4
    .param p1, "appType"    # I

    .line 418
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager;

    .line 419
    .local v0, "manager":Landroid/car/CarAppFocusManager;
    iget-object v1, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mCallback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    .line 420
    .local v1, "callback":Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 423
    :cond_0
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Landroid/car/-$$Lambda$CarAppFocusManager$IAppFocusOwnershipCallbackImpl$qTHeNucsOtp4FiO9TiUGyKE18eo;

    invoke-direct {v3, v1, p1}, Landroid/car/-$$Lambda$CarAppFocusManager$IAppFocusOwnershipCallbackImpl$qTHeNucsOtp4FiO9TiUGyKE18eo;-><init>(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 426
    return-void

    .line 421
    :cond_1
    :goto_0
    return-void
.end method

.method public onAppFocusOwnershipLost(I)V
    .locals 4
    .param p1, "appType"    # I

    .line 406
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager;

    .line 407
    .local v0, "manager":Landroid/car/CarAppFocusManager;
    iget-object v1, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mCallback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    .line 408
    .local v1, "callback":Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 411
    :cond_0
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Landroid/car/-$$Lambda$CarAppFocusManager$IAppFocusOwnershipCallbackImpl$UuCAjgDpuxMhRQhsLVGujMv9AyI;

    invoke-direct {v3, v1, p1}, Landroid/car/-$$Lambda$CarAppFocusManager$IAppFocusOwnershipCallbackImpl$UuCAjgDpuxMhRQhsLVGujMv9AyI;-><init>(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 414
    return-void

    .line 409
    :cond_1
    :goto_0
    return-void
.end method

.method public removeAppType(I)V
    .locals 2
    .param p1, "appType"    # I

    .line 393
    iget-object v0, p0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->mAppTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 394
    return-void
.end method
