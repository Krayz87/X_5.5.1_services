.class public final Landroid/car/vms/VmsSubscriptionHelper;
.super Ljava/lang/Object;
.source "VmsSubscriptionHelper.java"


# instance fields
.field private final mLayerSubscriptions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsLayer;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private mPendingUpdate:Z

.field private final mPublisherSubscriptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/car/vms/VmsLayer;",
            "Landroid/util/SparseBooleanArray;",
            ">;"
        }
    .end annotation
.end field

.field private final mUpdateHandler:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsAssociatedLayer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsAssociatedLayer;",
            ">;>;)V"
        }
    .end annotation

    .line 58
    .local p1, "updateHandler":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Landroid/car/vms/VmsAssociatedLayer;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    .line 44
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLayerSubscriptions:Ljava/util/Set;

    .line 47
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPublisherSubscriptions:Ljava/util/Map;

    .line 59
    const-string/jumbo v0, "updateHandler cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/util/function/Consumer;

    iput-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mUpdateHandler:Ljava/util/function/Consumer;

    .line 60
    return-void
.end method

.method public static synthetic lambda$1bSkcP5XRksL1jsdWdzfHaDGHyU(Ljava/util/Map$Entry;)Landroid/car/vms/VmsAssociatedLayer;
    .locals 0

    invoke-static {p0}, Landroid/car/vms/VmsSubscriptionHelper;->toAssociatedLayer(Ljava/util/Map$Entry;)Landroid/car/vms/VmsAssociatedLayer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getSubscriptions$1(Landroid/car/vms/VmsLayer;)Landroid/car/vms/VmsAssociatedLayer;
    .locals 2
    .param p0, "layer"    # Landroid/car/vms/VmsLayer;

    .line 129
    new-instance v0, Landroid/car/vms/VmsAssociatedLayer;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/car/vms/VmsAssociatedLayer;-><init>(Landroid/car/vms/VmsLayer;Ljava/util/Set;)V

    return-object v0
.end method

.method static synthetic lambda$subscribe$0(Landroid/car/vms/VmsLayer;)Landroid/util/SparseBooleanArray;
    .locals 1
    .param p0, "ignored"    # Landroid/car/vms/VmsLayer;

    .line 82
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    return-object v0
.end method

.method private publishSubscriptionUpdate()V
    .locals 3

    .line 137
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 138
    :try_start_0
    iget-boolean v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    if-eqz v1, :cond_0

    .line 139
    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mUpdateHandler:Ljava/util/function/Consumer;

    invoke-virtual {p0}, Landroid/car/vms/VmsSubscriptionHelper;->getSubscriptions()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 141
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    .line 142
    monitor-exit v0

    .line 143
    return-void

    .line 142
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static toAssociatedLayer(Ljava/util/Map$Entry;)Landroid/car/vms/VmsAssociatedLayer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Landroid/car/vms/VmsLayer;",
            "Landroid/util/SparseBooleanArray;",
            ">;)",
            "Landroid/car/vms/VmsAssociatedLayer;"
        }
    .end annotation

    .line 147
    .local p0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/car/vms/VmsLayer;Landroid/util/SparseBooleanArray;>;"
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseBooleanArray;

    .line 148
    .local v0, "providerIdArray":Landroid/util/SparseBooleanArray;
    new-instance v1, Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(I)V

    .line 149
    .local v1, "providerIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 150
    invoke-virtual {v0, v2}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 149
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 152
    .end local v2    # "i":I
    :cond_0
    new-instance v2, Landroid/car/vms/VmsAssociatedLayer;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/vms/VmsLayer;

    invoke-direct {v2, v3, v1}, Landroid/car/vms/VmsAssociatedLayer;-><init>(Landroid/car/vms/VmsLayer;Ljava/util/Set;)V

    return-object v2
.end method


# virtual methods
.method public getSubscriptions()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsAssociatedLayer;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLayerSubscriptions:Ljava/util/Set;

    .line 128
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$4KOBp00snLAYhcGqXbddi7ERjOU;->INSTANCE:Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$4KOBp00snLAYhcGqXbddi7ERjOU;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPublisherSubscriptions:Ljava/util/Map;

    .line 130
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$YCza2o8BZ9cUHZMh0u_iLg-u6Pc;

    invoke-direct {v2, p0}, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$YCza2o8BZ9cUHZMh0u_iLg-u6Pc;-><init>(Landroid/car/vms/VmsSubscriptionHelper;)V

    .line 131
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    sget-object v2, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$1bSkcP5XRksL1jsdWdzfHaDGHyU;->INSTANCE:Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$1bSkcP5XRksL1jsdWdzfHaDGHyU;

    .line 132
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 127
    invoke-static {v0, v1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 133
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 127
    return-object v0
.end method

.method public synthetic lambda$getSubscriptions$2$VmsSubscriptionHelper(Ljava/util/Map$Entry;)Z
    .locals 2
    .param p1, "entry"    # Ljava/util/Map$Entry;

    .line 131
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLayerSubscriptions:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 66
    const-string/jumbo v0, "layer cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 67
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 68
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLayerSubscriptions:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    .line 71
    :cond_0
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriptionHelper;->publishSubscriptionUpdate()V

    .line 72
    monitor-exit v0

    .line 73
    return-void

    .line 72
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 3
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "providerId"    # I

    .line 79
    const-string/jumbo v0, "layer cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 80
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPublisherSubscriptions:Ljava/util/Map;

    sget-object v2, Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;->INSTANCE:Landroid/car/vms/-$$Lambda$VmsSubscriptionHelper$DEoibnAzFzopdSfPOCVQwF3NqGg;

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseBooleanArray;

    .line 83
    .local v1, "providerIds":Landroid/util/SparseBooleanArray;
    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 84
    const/4 v2, 0x1

    invoke-virtual {v1, p2, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 85
    iput-boolean v2, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    .line 87
    :cond_0
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriptionHelper;->publishSubscriptionUpdate()V

    .line 88
    .end local v1    # "providerIds":Landroid/util/SparseBooleanArray;
    monitor-exit v0

    .line 89
    return-void

    .line 88
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 95
    const-string/jumbo v0, "layer cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 96
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 97
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLayerSubscriptions:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 98
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    .line 100
    :cond_0
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriptionHelper;->publishSubscriptionUpdate()V

    .line 101
    monitor-exit v0

    .line 102
    return-void

    .line 101
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 3
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "providerId"    # I

    .line 108
    const-string/jumbo v0, "layer cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 109
    iget-object v0, p0, Landroid/car/vms/VmsSubscriptionHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 110
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPublisherSubscriptions:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseBooleanArray;

    .line 111
    .local v1, "providerIds":Landroid/util/SparseBooleanArray;
    if-eqz v1, :cond_1

    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 112
    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 113
    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    if-nez v2, :cond_0

    .line 114
    iget-object v2, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPublisherSubscriptions:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    :cond_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/car/vms/VmsSubscriptionHelper;->mPendingUpdate:Z

    .line 118
    :cond_1
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriptionHelper;->publishSubscriptionUpdate()V

    .line 119
    .end local v1    # "providerIds":Landroid/util/SparseBooleanArray;
    monitor-exit v0

    .line 120
    return-void

    .line 119
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
