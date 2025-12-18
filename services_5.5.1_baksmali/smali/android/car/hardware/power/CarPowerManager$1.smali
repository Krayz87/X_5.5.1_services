.class Landroid/car/hardware/power/CarPowerManager$1;
.super Landroid/car/hardware/power/ICarPowerStateListener$Stub;
.source "CarPowerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/hardware/power/CarPowerManager;->setServiceForListenerLocked(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/hardware/power/CarPowerManager;

.field final synthetic val$useCompletion:Z


# direct methods
.method constructor <init>(Landroid/car/hardware/power/CarPowerManager;Z)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/hardware/power/CarPowerManager;

    .line 230
    iput-object p1, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    iput-boolean p2, p0, Landroid/car/hardware/power/CarPowerManager$1;->val$useCompletion:Z

    invoke-direct {p0}, Landroid/car/hardware/power/ICarPowerStateListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(I)V
    .locals 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 233
    iget-boolean v0, p0, Landroid/car/hardware/power/CarPowerManager$1;->val$useCompletion:Z

    if-eqz v0, :cond_1

    .line 236
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v0}, Landroid/car/hardware/power/CarPowerManager;->access$000(Landroid/car/hardware/power/CarPowerManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 238
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v1, p1}, Landroid/car/hardware/power/CarPowerManager;->access$100(Landroid/car/hardware/power/CarPowerManager;I)V

    .line 239
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v1}, Landroid/car/hardware/power/CarPowerManager;->access$200(Landroid/car/hardware/power/CarPowerManager;)Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    move-result-object v1

    .line 240
    .local v1, "listenerWithCompletion":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;
    iget-object v2, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v2}, Landroid/car/hardware/power/CarPowerManager;->access$300(Landroid/car/hardware/power/CarPowerManager;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v2

    .line 241
    .local v2, "future":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    if-eqz v1, :cond_0

    .line 244
    invoke-interface {v1, p1, v2}, Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;->onStateChanged(ILjava/util/concurrent/CompletableFuture;)V

    .line 246
    .end local v1    # "listenerWithCompletion":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;
    .end local v2    # "future":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    :cond_0
    goto :goto_0

    .line 241
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 248
    :cond_1
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v0}, Landroid/car/hardware/power/CarPowerManager;->access$000(Landroid/car/hardware/power/CarPowerManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 249
    :try_start_2
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager$1;->this$0:Landroid/car/hardware/power/CarPowerManager;

    invoke-static {v1}, Landroid/car/hardware/power/CarPowerManager;->access$400(Landroid/car/hardware/power/CarPowerManager;)Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    move-result-object v1

    .line 250
    .local v1, "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 252
    if-eqz v1, :cond_2

    .line 253
    invoke-interface {v1, p1}, Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;->onStateChanged(I)V

    .line 256
    .end local v1    # "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    :cond_2
    :goto_0
    return-void

    .line 250
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method
