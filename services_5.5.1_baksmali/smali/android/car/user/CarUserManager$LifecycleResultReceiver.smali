.class Landroid/car/user/CarUserManager$LifecycleResultReceiver;
.super Lcom/android/internal/os/IResultReceiver$Stub;
.source "CarUserManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/user/CarUserManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LifecycleResultReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/user/CarUserManager;


# direct methods
.method private constructor <init>(Landroid/car/user/CarUserManager;)V
    .locals 0

    .line 556
    iput-object p1, p0, Landroid/car/user/CarUserManager$LifecycleResultReceiver;->this$0:Landroid/car/user/CarUserManager;

    invoke-direct {p0}, Lcom/android/internal/os/IResultReceiver$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/user/CarUserManager;Landroid/car/user/CarUserManager$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/user/CarUserManager;
    .param p2, "x1"    # Landroid/car/user/CarUserManager$1;

    .line 556
    invoke-direct {p0, p1}, Landroid/car/user/CarUserManager$LifecycleResultReceiver;-><init>(Landroid/car/user/CarUserManager;)V

    return-void
.end method

.method static synthetic lambda$send$0(Landroid/car/user/CarUserManager$UserLifecycleListener;Landroid/car/user/CarUserManager$UserLifecycleEvent;)V
    .locals 0
    .param p0, "listener"    # Landroid/car/user/CarUserManager$UserLifecycleListener;
    .param p1, "event"    # Landroid/car/user/CarUserManager$UserLifecycleEvent;

    .line 584
    invoke-interface {p0, p1}, Landroid/car/user/CarUserManager$UserLifecycleListener;->onEvent(Landroid/car/user/CarUserManager$UserLifecycleEvent;)V

    return-void
.end method


# virtual methods
.method public send(ILandroid/os/Bundle;)V
    .locals 10
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .line 559
    if-nez p2, :cond_0

    .line 560
    invoke-static {}, Landroid/car/user/CarUserManager;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received result ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") without data"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    return-void

    .line 563
    :cond_0
    const/16 v0, -0x2710

    const-string/jumbo v1, "previous_user"

    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 564
    .local v0, "from":I
    move v1, p1

    .line 565
    .local v1, "to":I
    const-string v2, "action"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 566
    .local v2, "eventType":I
    new-instance v3, Landroid/car/user/CarUserManager$UserLifecycleEvent;

    invoke-direct {v3, v2, v0, v1}, Landroid/car/user/CarUserManager$UserLifecycleEvent;-><init>(III)V

    .line 568
    .local v3, "event":Landroid/car/user/CarUserManager$UserLifecycleEvent;
    iget-object v4, p0, Landroid/car/user/CarUserManager$LifecycleResultReceiver;->this$0:Landroid/car/user/CarUserManager;

    invoke-static {v4}, Landroid/car/user/CarUserManager;->access$300(Landroid/car/user/CarUserManager;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 569
    :try_start_0
    iget-object v5, p0, Landroid/car/user/CarUserManager$LifecycleResultReceiver;->this$0:Landroid/car/user/CarUserManager;

    invoke-static {v5}, Landroid/car/user/CarUserManager;->access$400(Landroid/car/user/CarUserManager;)Landroid/util/ArrayMap;

    move-result-object v5

    .line 570
    .local v5, "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/car/user/CarUserManager$UserLifecycleListener;Ljava/util/concurrent/Executor;>;"
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 571
    if-nez v5, :cond_1

    .line 572
    invoke-static {}, Landroid/car/user/CarUserManager;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "No listeners for event "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    return-void

    .line 575
    :cond_1
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v4

    .line 576
    .local v4, "size":I
    const v6, 0x24aa8

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    .line 577
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const/4 v8, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    .line 576
    invoke-static {v6, v7}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 578
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v4, :cond_2

    .line 579
    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/car/user/CarUserManager$UserLifecycleListener;

    .line 580
    .local v7, "listener":Landroid/car/user/CarUserManager$UserLifecycleListener;
    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/concurrent/Executor;

    .line 584
    .local v8, "executor":Ljava/util/concurrent/Executor;
    new-instance v9, Landroid/car/user/-$$Lambda$CarUserManager$LifecycleResultReceiver$Kgwbj3nfsIZYdLn8tfDQuH3GuGw;

    invoke-direct {v9, v7, v3}, Landroid/car/user/-$$Lambda$CarUserManager$LifecycleResultReceiver$Kgwbj3nfsIZYdLn8tfDQuH3GuGw;-><init>(Landroid/car/user/CarUserManager$UserLifecycleListener;Landroid/car/user/CarUserManager$UserLifecycleEvent;)V

    invoke-interface {v8, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 578
    .end local v7    # "listener":Landroid/car/user/CarUserManager$UserLifecycleListener;
    .end local v8    # "executor":Ljava/util/concurrent/Executor;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 586
    .end local v6    # "i":I
    :cond_2
    return-void

    .line 570
    .end local v4    # "size":I
    .end local v5    # "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/car/user/CarUserManager$UserLifecycleListener;Ljava/util/concurrent/Executor;>;"
    :catchall_0
    move-exception v5

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v5
.end method
