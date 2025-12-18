.class public Lcom/android/car/internal/CarRatedListeners;
.super Ljava/lang/Object;
.source "CarRatedListeners.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Event",
        "ListenerType:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected mLastUpdateTime:J

.field private final mListenersToRate:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TEvent",
            "ListenerType;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mUpdateRate:I


# direct methods
.method protected constructor <init>(I)V
    .locals 2
    .param p1, "rate"    # I

    .line 37
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    .line 35
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/car/internal/CarRatedListeners;->mLastUpdateTime:J

    .line 38
    iput p1, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    .line 39
    return-void
.end method


# virtual methods
.method public addAndUpdateRate(Ljava/lang/Object;I)Z
    .locals 3
    .param p2, "updateRate"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TEvent",
            "ListenerType;",
            "I)Z"
        }
    .end annotation

    .line 81
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    .local p1, "listener":Ljava/lang/Object;, "TEventListenerType;"
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 82
    .local v0, "oldUpdateRate":Ljava/lang/Integer;
    iget v1, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    if-le v1, p2, :cond_0

    .line 83
    iput p2, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    .line 84
    const/4 v1, 0x1

    return v1

    .line 85
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    if-ne v1, v2, :cond_1

    .line 86
    iget-object v1, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    .line 88
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TEvent",
            "ListenerType;",
            ")Z"
        }
    .end annotation

    .line 43
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    .local p1, "listener":Ljava/lang/Object;, "TEventListenerType;"
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getListeners()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TEvent",
            "ListenerType;",
            ">;"
        }
    .end annotation

    .line 92
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRate()I
    .locals 1

    .line 47
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    iget v0, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 70
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TEvent",
            "ListenerType;",
            ")Z"
        }
    .end annotation

    .line 57
    .local p0, "this":Lcom/android/car/internal/CarRatedListeners;, "Lcom/android/car/internal/CarRatedListeners<TEventListenerType;>;"
    .local p1, "listener":Ljava/lang/Object;, "TEventListenerType;"
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 59
    return v1

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/android/car/internal/CarRatedListeners;->mListenersToRate:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 62
    .local v0, "updateRate":Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    if-eq v2, v3, :cond_1

    .line 63
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/car/internal/CarRatedListeners;->mUpdateRate:I

    .line 64
    const/4 v1, 0x1

    return v1

    .line 66
    :cond_1
    return v1
.end method
