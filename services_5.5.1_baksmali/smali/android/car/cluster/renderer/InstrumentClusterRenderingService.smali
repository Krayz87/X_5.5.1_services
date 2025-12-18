.class public abstract Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
.super Landroid/app/Service;
.source "InstrumentClusterRenderingService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/cluster/renderer/InstrumentClusterRenderingService$NavigationBinder;,
        Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;,
        Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    }
.end annotation


# static fields
.field private static final BITMAP_QUERY_HEIGHT:Ljava/lang/String; = "h"

.field private static final BITMAP_QUERY_OFFLANESALPHA:Ljava/lang/String; = "offLanesAlpha"

.field private static final BITMAP_QUERY_WIDTH:Ljava/lang/String; = "w"

.field public static final EXTRA_BUNDLE_KEY_FOR_INSTRUMENT_CLUSTER_HELPER:Ljava/lang/String; = "android.car.cluster.renderer.IInstrumentClusterHelper"

.field private static final IMAGE_CACHE_SIZE_BYTES:I = 0x400000

.field private static final TAG:Ljava/lang/String; = "CAR.L.CLUSTER"


# instance fields
.field private mActivityOptions:Landroid/app/ActivityOptions;

.field private mActivityState:Landroid/car/cluster/ClusterActivityState;

.field private final mCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mInstrumentClusterHelper:Landroid/car/cluster/renderer/IInstrumentClusterHelper;

.field private final mLock:Ljava/lang/Object;

.field private mNavContextOwner:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

.field private mNavigationComponent:Landroid/content/ComponentName;

.field private mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

.field private final mUiHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 86
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 102
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mUiHandler:Landroid/os/Handler;

    .line 104
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    .line 117
    new-instance v0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$1;

    const/high16 v1, 0x400000

    invoke-direct {v0, p0, v1}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$1;-><init>(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;I)V

    iput-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mCache:Landroid/util/LruCache;

    return-void
.end method

.method static synthetic access$100(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;

    .line 86
    iget-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$202(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;)Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .locals 0
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .param p1, "x1"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    .line 86
    iput-object p1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavContextOwner:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    return-object p1
.end method

.method static synthetic access$300(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;

    .line 86
    iget-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mUiHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;

    .line 86
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->updateNavigationActivity()V

    return-void
.end method

.method static synthetic access$500(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;

    .line 86
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->assertClusterManagerPermission()V

    return-void
.end method

.method static synthetic access$600(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .param p1, "x1"    # Ljava/util/function/Supplier;

    .line 86
    invoke-direct {p0, p1}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->runAndWaitResult(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private assertClusterManagerPermission()V
    .locals 2

    .line 543
    const-string v0, "android.car.permission.CAR_NAVIGATION_MANAGER"

    invoke-virtual {p0, v0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 547
    return-void

    .line 545
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "requires android.car.permission.CAR_NAVIGATION_MANAGER"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getClusterHelper()Landroid/car/cluster/renderer/IInstrumentClusterHelper;
    .locals 3

    .line 230
    iget-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 231
    :try_start_0
    iget-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mInstrumentClusterHelper:Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    if-nez v1, :cond_0

    .line 232
    const-string/jumbo v1, "mInstrumentClusterHelper still null, should wait until onBind"

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    :cond_0
    iget-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mInstrumentClusterHelper:Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    monitor-exit v0

    return-object v1

    .line 236
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getComponentFromPackage(Ljava/lang/String;)Landroid/content/ComponentName;
    .locals 7
    .param p1, "packageName"    # Ljava/lang/String;

    .line 375
    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 378
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    const-string v1, "android.car.permission.CAR_DISPLAY_IN_CLUSTER"

    invoke-virtual {v0, v1, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    const-string v4, "CAR.L.CLUSTER"

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    .line 380
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    const/4 v5, 0x1

    aput-object v1, v2, v5

    const-string v1, "Package \'%s\' doesn\'t have permission %s"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    return-object v3

    .line 385
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 386
    const-string v2, "android.car.cluster.NAVIGATION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 387
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 388
    .local v1, "intent":Landroid/content/Intent;
    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 390
    .local v2, "resolveList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 391
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v6}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_0

    .line 397
    :cond_1
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v3}, Landroid/content/pm/ResolveInfo;->getComponentInfo()Landroid/content/pm/ComponentInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/ComponentInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    return-object v3

    .line 392
    :cond_2
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to resolve an intent: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    return-object v3
.end method

.method private getNavigationComponentByOwner(Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;)Landroid/content/ComponentName;
    .locals 5
    .param p1, "contextOwner"    # Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    .line 355
    iget-object v0, p1, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mPackageNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 356
    .local v1, "packageName":Ljava/lang/String;
    invoke-direct {p0, v1}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getComponentFromPackage(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    .line 357
    .local v2, "component":Landroid/content/ComponentName;
    if-eqz v2, :cond_1

    .line 358
    const/4 v0, 0x3

    const-string v3, "CAR.L.CLUSTER"

    invoke-static {v3, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Found component: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    :cond_0
    return-object v2

    .line 363
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v2    # "component":Landroid/content/ComponentName;
    :cond_1
    goto :goto_0

    .line 364
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .locals 2

    .line 368
    iget-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 369
    :try_start_0
    iget-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavContextOwner:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    monitor-exit v0

    return-object v1

    .line 370
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic lambda$runAndWaitResult$0(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/function/Supplier;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1
    .param p0, "result"    # Ljava/util/concurrent/atomic/AtomicReference;
    .param p1, "supplier"    # Ljava/util/function/Supplier;
    .param p2, "latch"    # Ljava/util/concurrent/CountDownLatch;

    .line 554
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 555
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 556
    return-void
.end method

.method private runAndWaitResult(Ljava/util/function/Supplier;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 550
    .local p1, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TE;>;"
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 551
    .local v0, "latch":Ljava/util/concurrent/CountDownLatch;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 553
    .local v1, "result":Ljava/util/concurrent/atomic/AtomicReference;, "Ljava/util/concurrent/atomic/AtomicReference<TE;>;"
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mUiHandler:Landroid/os/Handler;

    new-instance v3, Landroid/car/cluster/renderer/-$$Lambda$InstrumentClusterRenderingService$JweI-cTA5lii-BX7H5cYtPD9N7U;

    invoke-direct {v3, v1, p1, v0}, Landroid/car/cluster/renderer/-$$Lambda$InstrumentClusterRenderingService$JweI-cTA5lii-BX7H5cYtPD9N7U;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/function/Supplier;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 559
    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 562
    nop

    .line 563
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 560
    :catch_0
    move-exception v2

    .line 561
    .local v2, "e":Ljava/lang/InterruptedException;
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method

.method private updateNavigationActivity()V
    .locals 6

    .line 304
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    move-result-object v0

    .line 306
    .local v0, "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    const-string v1, "CAR.L.CLUSTER"

    const/4 v2, 0x3

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 307
    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object v0, v3, v4

    const-string/jumbo v4, "updateNavigationActivity (mActivityOptions: %s, mActivityState: %s, mNavContextOwnerUid: %s)"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    :cond_0
    if-eqz v0, :cond_8

    iget v3, v0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mUid:I

    if-eqz v3, :cond_8

    iget-object v3, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    if-eqz v3, :cond_8

    iget-object v3, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    if-eqz v3, :cond_8

    .line 313
    invoke-virtual {v3}, Landroid/car/cluster/ClusterActivityState;->isVisible()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 322
    :cond_1
    invoke-direct {p0, v0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationComponentByOwner(Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;)Landroid/content/ComponentName;

    move-result-object v3

    .line 323
    .local v3, "component":Landroid/content/ComponentName;
    iget-object v4, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavigationComponent:Landroid/content/ComponentName;

    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 325
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 326
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Already launched component: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    :cond_2
    return-void

    .line 331
    :cond_3
    if-nez v3, :cond_5

    .line 332
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 333
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No component found for owner: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    :cond_4
    return-void

    .line 338
    :cond_5
    invoke-virtual {p0, v3}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->startNavigationActivity(Landroid/content/ComponentName;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 339
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 340
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to launch component: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    :cond_6
    return-void

    .line 345
    :cond_7
    iput-object v3, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavigationComponent:Landroid/content/ComponentName;

    .line 346
    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->onNavigationComponentLaunched()V

    .line 347
    return-void

    .line 315
    .end local v3    # "component":Landroid/content/ComponentName;
    :cond_8
    :goto_0
    iget-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavigationComponent:Landroid/content/ComponentName;

    if-eqz v1, :cond_9

    .line 316
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavigationComponent:Landroid/content/ComponentName;

    .line 317
    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->onNavigationComponentReleased()V

    .line 319
    :cond_9
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 473
    iget-object v0, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 474
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "**"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "**"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 475
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "renderer binder: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 476
    iget-object v1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    if-eqz v1, :cond_0

    .line 477
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "navigation renderer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    invoke-static {v2}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;->access$000(Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;)Landroid/car/cluster/renderer/NavigationRenderer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 479
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "navigation focus owner: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 480
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "activity options: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 481
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "activity state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 482
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current nav component: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mNavigationComponent:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 483
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current nav packages: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    move-result-object v2

    iget-object v2, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mPackageNames:Ljava/util/Set;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 484
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "mInstrumentClusterHelper"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mInstrumentClusterHelper:Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 485
    monitor-exit v0

    .line 486
    return-void

    .line 485
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 587
    const-string v0, "CAR.L.CLUSTER"

    const/4 v1, 0x0

    :try_start_0
    const-string/jumbo v2, "w"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "h"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 588
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 594
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    move-result-object v2

    .line 595
    .local v2, "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    if-nez v2, :cond_0

    .line 596
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No context owner available while fetching: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    return-object v1

    .line 600
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 601
    .local v3, "host":Ljava/lang/String;
    iget-object v4, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mAuthorities:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 602
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Uri points to an authority not handled by the current context owner: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " (valid authorities: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mAuthorities:Ljava/util/Set;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    return-object v1

    .line 609
    :cond_1
    iget v4, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mUid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 610
    .local v4, "userId":I
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "@"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    .line 613
    .local v5, "filteredUid":Landroid/net/Uri;
    const/4 v6, 0x3

    invoke-static {v0, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 614
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Requesting bitmap: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    :cond_2
    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string/jumbo v7, "r"

    .line 617
    invoke-virtual {v6, v5, v7}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 618
    .local v6, "fileDesc":Landroid/os/ParcelFileDescriptor;
    if-eqz v6, :cond_4

    .line 619
    nop

    .line 620
    :try_start_1
    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v7

    .line 619
    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 621
    .local v7, "bitmap":Landroid/graphics/Bitmap;
    nop

    .line 625
    if-eqz v6, :cond_3

    :try_start_2
    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 621
    :cond_3
    return-object v7

    .line 616
    .end local v7    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v7

    goto :goto_0

    .line 623
    :cond_4
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to create pipe for uri string: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 625
    if-eqz v6, :cond_5

    :try_start_4
    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 628
    .end local v2    # "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .end local v3    # "host":Ljava/lang/String;
    .end local v4    # "userId":I
    .end local v5    # "filteredUid":Landroid/net/Uri;
    .end local v6    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    :cond_5
    goto :goto_2

    .line 616
    .restart local v2    # "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .restart local v3    # "host":Ljava/lang/String;
    .restart local v4    # "userId":I
    .restart local v5    # "filteredUid":Landroid/net/Uri;
    .restart local v6    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    :goto_0
    if-eqz v6, :cond_6

    :try_start_5
    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v8

    :try_start_6
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .end local p1    # "uri":Landroid/net/Uri;
    :cond_6
    :goto_1
    throw v7

    .line 589
    .end local v2    # "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .end local v3    # "host":Ljava/lang/String;
    .end local v4    # "userId":I
    .end local v5    # "filteredUid":Landroid/net/Uri;
    .end local v6    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    .restart local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_7
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Uri must have \'w\' and \'h\' query parameters"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 626
    .restart local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catch_0
    move-exception v2

    .line 627
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to fetch uri: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 629
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    return-object v1
.end method

.method public getBitmap(Landroid/net/Uri;II)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 637
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getBitmap(Landroid/net/Uri;IIF)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getBitmap(Landroid/net/Uri;IIF)Landroid/graphics/Bitmap;
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "offLanesAlpha"    # F

    .line 659
    const-string v0, "CAR.L.CLUSTER"

    if-lez p2, :cond_b

    if-lez p3, :cond_b

    .line 662
    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-ltz v1, :cond_a

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p4, v1

    if-gtz v1, :cond_a

    .line 667
    const/4 v1, 0x0

    :try_start_0
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationContextOwner()Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;

    move-result-object v2

    .line 668
    .local v2, "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    if-nez v2, :cond_0

    .line 669
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No context owner available while fetching: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    return-object v1

    .line 673
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    const-string/jumbo v4, "w"

    .line 674
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "h"

    .line 675
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    const-string/jumbo v4, "offLanesAlpha"

    .line 676
    invoke-static {p4}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 677
    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    move-object p1, v3

    .line 679
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 681
    .local v3, "host":Ljava/lang/String;
    iget-object v4, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mAuthorities:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 682
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Uri points to an authority not handled by the current context owner: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " (valid authorities: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mAuthorities:Ljava/util/Set;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    return-object v1

    .line 689
    :cond_1
    iget v4, v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;->mUid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 690
    .local v4, "userId":I
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "@"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    .line 692
    .local v5, "filteredUid":Landroid/net/Uri;
    iget-object v6, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mCache:Landroid/util/LruCache;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 693
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    if-nez v6, :cond_9

    .line 695
    const/4 v7, 0x3

    invoke-static {v0, v7}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 696
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Requesting bitmap: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    :cond_2
    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string/jumbo v8, "r"

    .line 699
    invoke-virtual {v7, v5, v8}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 700
    .local v7, "fileDesc":Landroid/os/ParcelFileDescriptor;
    if-eqz v7, :cond_4

    .line 701
    :try_start_1
    invoke-virtual {v7}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v8

    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v6, v8

    .line 702
    nop

    .line 706
    if-eqz v7, :cond_3

    :try_start_2
    invoke-virtual {v7}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 702
    :cond_3
    return-object v6

    .line 698
    :catchall_0
    move-exception v8

    goto :goto_0

    .line 704
    :cond_4
    :try_start_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to create pipe for uri string: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 706
    if-eqz v7, :cond_5

    :try_start_4
    invoke-virtual {v7}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 707
    .end local v7    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    :cond_5
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ne v7, p2, :cond_6

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-eq v7, p3, :cond_7

    .line 708
    :cond_6
    const/4 v7, 0x1

    invoke-static {v6, p2, p3, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    move-object v6, v7

    .line 710
    :cond_7
    iget-object v7, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mCache:Landroid/util/LruCache;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8, v6}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    .line 698
    .restart local v7    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    :goto_0
    if-eqz v7, :cond_8

    :try_start_5
    invoke-virtual {v7}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v9

    :try_start_6
    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "width":I
    .end local p3    # "height":I
    .end local p4    # "offLanesAlpha":F
    :cond_8
    :goto_1
    throw v8
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 712
    .end local v7    # "fileDesc":Landroid/os/ParcelFileDescriptor;
    .restart local p0    # "this":Landroid/car/cluster/renderer/InstrumentClusterRenderingService;
    .restart local p1    # "uri":Landroid/net/Uri;
    .restart local p2    # "width":I
    .restart local p3    # "height":I
    .restart local p4    # "offLanesAlpha":F
    :cond_9
    :goto_2
    return-object v6

    .line 713
    .end local v2    # "contextOwner":Landroid/car/cluster/renderer/InstrumentClusterRenderingService$ContextOwner;
    .end local v3    # "host":Ljava/lang/String;
    .end local v4    # "userId":I
    .end local v5    # "filteredUid":Landroid/net/Uri;
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v2

    .line 714
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to fetch uri: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 716
    .end local v2    # "e":Ljava/io/IOException;
    return-object v1

    .line 663
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "offLanesAlpha must be between [0, 1]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 660
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Width and height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract getNavigationRenderer()Landroid/car/cluster/renderer/NavigationRenderer;
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 173
    const-string v0, "CAR.L.CLUSTER"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onBind, intent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAR.L.CLUSTER"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    :cond_0
    const-string v0, "android.car.cluster.renderer.IInstrumentClusterHelper"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 178
    .local v0, "bundle":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 179
    .local v1, "binder":Landroid/os/IBinder;
    if-eqz v0, :cond_1

    .line 180
    const-string v2, "android.car.cluster.renderer.IInstrumentClusterHelper"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 182
    :cond_1
    if-nez v1, :cond_2

    .line 183
    const-string v2, "CAR.L.CLUSTER"

    const-string v3, "IInstrumentClusterHelper not passed through binder"

    invoke-static {v2, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 185
    :cond_2
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 186
    :try_start_0
    invoke-static {v1}, Landroid/car/cluster/renderer/IInstrumentClusterHelper$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    move-result-object v3

    iput-object v3, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mInstrumentClusterHelper:Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    .line 187
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    :goto_0
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    if-nez v2, :cond_3

    .line 190
    new-instance v2, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    invoke-virtual {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getNavigationRenderer()Landroid/car/cluster/renderer/NavigationRenderer;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;-><init>(Landroid/car/cluster/renderer/InstrumentClusterRenderingService;Landroid/car/cluster/renderer/NavigationRenderer;)V

    iput-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    .line 193
    :cond_3
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mRendererBinder:Landroid/car/cluster/renderer/InstrumentClusterRenderingService$RendererBinder;

    return-object v2

    .line 187
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public onKeyEvent(Landroid/view/KeyEvent;)V
    .locals 0
    .param p1, "keyEvent"    # Landroid/view/KeyEvent;

    .line 209
    return-void
.end method

.method public onNavigationComponentLaunched()V
    .locals 0

    .line 217
    return-void
.end method

.method public onNavigationComponentReleased()V
    .locals 0

    .line 226
    return-void
.end method

.method public setClusterActivityLaunchOptions(Landroid/app/ActivityOptions;)V
    .locals 0
    .param p1, "activityOptions"    # Landroid/app/ActivityOptions;

    .line 445
    iput-object p1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    .line 446
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->updateNavigationActivity()V

    .line 447
    return-void
.end method

.method public setClusterActivityLaunchOptions(Ljava/lang/String;Landroid/app/ActivityOptions;)V
    .locals 0
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "activityOptions"    # Landroid/app/ActivityOptions;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 433
    invoke-virtual {p0, p2}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->setClusterActivityLaunchOptions(Landroid/app/ActivityOptions;)V

    .line 434
    return-void
.end method

.method public setClusterActivityState(Landroid/car/cluster/ClusterActivityState;)V
    .locals 0
    .param p1, "state"    # Landroid/car/cluster/ClusterActivityState;

    .line 466
    iput-object p1, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    .line 467
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->updateNavigationActivity()V

    .line 468
    return-void
.end method

.method public setClusterActivityState(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "state"    # Landroid/os/Bundle;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 455
    invoke-static {p2}, Landroid/car/cluster/ClusterActivityState;->fromBundle(Landroid/os/Bundle;)Landroid/car/cluster/ClusterActivityState;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->setClusterActivityState(Landroid/car/cluster/ClusterActivityState;)V

    .line 456
    return-void
.end method

.method public startFixedActivityModeForDisplayAndUser(Landroid/content/Intent;Landroid/app/ActivityOptions;I)Z
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "options"    # Landroid/app/ActivityOptions;
    .param p3, "userId"    # I

    .line 262
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getClusterHelper()Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    move-result-object v0

    .line 263
    .local v0, "helper":Landroid/car/cluster/renderer/IInstrumentClusterHelper;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 264
    return v1

    .line 266
    :cond_0
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    if-eqz v2, :cond_1

    .line 267
    const-string v2, "android.car.cluster.ClusterActivityState"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    if-nez v3, :cond_1

    .line 268
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    iget-object v4, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    .line 269
    invoke-virtual {v4}, Landroid/car/cluster/ClusterActivityState;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    .line 268
    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p1

    .line 272
    :cond_1
    :try_start_0
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v2

    invoke-interface {v0, p1, v2, p3}, Landroid/car/cluster/renderer/IInstrumentClusterHelper;->startFixedActivityModeForDisplayAndUser(Landroid/content/Intent;Landroid/os/Bundle;I)Z

    move-result v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 274
    :catch_0
    move-exception v2

    .line 275
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Remote exception from car service"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 278
    .end local v2    # "e":Landroid/os/RemoteException;
    return v1
.end method

.method protected startNavigationActivity(Landroid/content/ComponentName;)Z
    .locals 8
    .param p1, "component"    # Landroid/content/ComponentName;

    .line 407
    const-string v0, "CAR.L.CLUSTER"

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 408
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 409
    iget-object v2, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityState:Landroid/car/cluster/ClusterActivityState;

    invoke-virtual {v2}, Landroid/car/cluster/ClusterActivityState;->toBundle()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "android.car.cluster.ClusterActivityState"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 410
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 412
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    sget-object v4, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, v3, v4}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->startActivityAsUser(Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    .line 413
    const-string v3, "Activity launched: %s (options: %s, displayId: %d)"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    aput-object v5, v4, v2

    const/4 v5, 0x1

    aput-object v1, v4, v5

    const/4 v6, 0x2

    iget-object v7, p0, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->mActivityOptions:Landroid/app/ActivityOptions;

    .line 414
    invoke-virtual {v7}, Landroid/app/ActivityOptions;->getLaunchDisplayId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v4, v6

    .line 413
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 423
    nop

    .line 424
    return v5

    .line 418
    :catch_0
    move-exception v3

    .line 421
    .local v3, "e":Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error trying to launch intent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ". Ignored"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 422
    return v2

    .line 415
    .end local v3    # "e":Ljava/lang/RuntimeException;
    :catch_1
    move-exception v3

    .line 416
    .local v3, "e":Landroid/content/ActivityNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to find activity for intent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    return v2
.end method

.method public stopFixedActivityMode(I)V
    .locals 4
    .param p1, "displayId"    # I

    .line 287
    invoke-direct {p0}, Landroid/car/cluster/renderer/InstrumentClusterRenderingService;->getClusterHelper()Landroid/car/cluster/renderer/IInstrumentClusterHelper;

    move-result-object v0

    .line 288
    .local v0, "helper":Landroid/car/cluster/renderer/IInstrumentClusterHelper;
    if-nez v0, :cond_0

    .line 289
    return-void

    .line 292
    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/cluster/renderer/IInstrumentClusterHelper;->stopFixedActivityMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    goto :goto_0

    .line 293
    :catch_0
    move-exception v1

    .line 294
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remote exception from car service, displayId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
