.class Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;
.super Landroid/car/ICarProjectionKeyEventHandler$Stub;
.source "CarProjectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/CarProjectionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ICarProjectionKeyEventHandlerImpl"
.end annotation


# instance fields
.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/CarProjectionManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/car/CarProjectionManager;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/CarProjectionManager;

    .line 811
    invoke-direct {p0}, Landroid/car/ICarProjectionKeyEventHandler$Stub;-><init>()V

    .line 812
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;->mManager:Ljava/lang/ref/WeakReference;

    .line 813
    return-void
.end method

.method synthetic constructor <init>(Landroid/car/CarProjectionManager;Landroid/car/CarProjectionManager$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/CarProjectionManager;
    .param p2, "x1"    # Landroid/car/CarProjectionManager$1;

    .line 806
    invoke-direct {p0, p1}, Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;-><init>(Landroid/car/CarProjectionManager;)V

    return-void
.end method

.method static synthetic lambda$onKeyEvent$0(Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;I)V
    .locals 0
    .param p0, "listener"    # Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;
    .param p1, "event"    # I

    .line 835
    invoke-interface {p0, p1}, Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;->onKeyEvent(I)V

    return-void
.end method


# virtual methods
.method public onKeyEvent(I)V
    .locals 7
    .param p1, "event"    # I

    .line 817
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received projection key event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    iget-object v0, p0, Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarProjectionManager;

    .line 819
    .local v0, "manager":Landroid/car/CarProjectionManager;
    if-nez v0, :cond_0

    .line 820
    return-void

    .line 823
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 824
    .local v1, "toDispatch":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;Ljava/util/concurrent/Executor;>;>;"
    invoke-static {v0}, Landroid/car/CarProjectionManager;->access$500(Landroid/car/CarProjectionManager;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 826
    :try_start_0
    invoke-static {v0}, Landroid/car/CarProjectionManager;->access$600(Landroid/car/CarProjectionManager;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 827
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;Landroid/car/CarProjectionManager$KeyEventHandlerRecord;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    iget-object v5, v5, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;->mSubscribedEvents:Ljava/util/BitSet;

    invoke-virtual {v5, p1}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 828
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    iget-object v6, v6, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 830
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;Landroid/car/CarProjectionManager$KeyEventHandlerRecord;>;"
    :cond_1
    goto :goto_0

    .line 831
    :cond_2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 833
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 834
    .local v3, "entry":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;Ljava/util/concurrent/Executor;>;"
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    .line 835
    .local v4, "listener":Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;
    iget-object v5, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/util/concurrent/Executor;

    new-instance v6, Landroid/car/-$$Lambda$CarProjectionManager$ICarProjectionKeyEventHandlerImpl$MBwgMQivjMBxVP_SaFQheO04TNY;

    invoke-direct {v6, v4, p1}, Landroid/car/-$$Lambda$CarProjectionManager$ICarProjectionKeyEventHandlerImpl$MBwgMQivjMBxVP_SaFQheO04TNY;-><init>(Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;I)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 836
    .end local v3    # "entry":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;Ljava/util/concurrent/Executor;>;"
    .end local v4    # "listener":Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;
    goto :goto_1

    .line 837
    :cond_3
    return-void

    .line 831
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method
