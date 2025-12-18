.class Landroid/car/hardware/CarSensorManager$1;
.super Lcom/android/car/internal/SingleMessageHandler;
.source "CarSensorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/hardware/CarSensorManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/car/internal/SingleMessageHandler<",
        "Landroid/car/hardware/CarSensorEvent;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/hardware/CarSensorManager;


# direct methods
.method constructor <init>(Landroid/car/hardware/CarSensorManager;Landroid/os/Looper;I)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/hardware/CarSensorManager;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "handledMessage"    # I

    .line 600
    iput-object p1, p0, Landroid/car/hardware/CarSensorManager$1;->this$0:Landroid/car/hardware/CarSensorManager;

    invoke-direct {p0, p2, p3}, Lcom/android/car/internal/SingleMessageHandler;-><init>(Landroid/os/Looper;I)V

    return-void
.end method


# virtual methods
.method protected handleEvent(Landroid/car/hardware/CarSensorEvent;)V
    .locals 3
    .param p1, "event"    # Landroid/car/hardware/CarSensorEvent;

    .line 604
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager$1;->this$0:Landroid/car/hardware/CarSensorManager;

    invoke-static {v0}, Landroid/car/hardware/CarSensorManager;->access$000(Landroid/car/hardware/CarSensorManager;)Landroid/util/SparseArray;

    move-result-object v0

    monitor-enter v0

    .line 605
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/CarSensorManager$1;->this$0:Landroid/car/hardware/CarSensorManager;

    invoke-static {v1}, Landroid/car/hardware/CarSensorManager;->access$000(Landroid/car/hardware/CarSensorManager;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p1, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    .line 606
    .local v1, "listeners":Landroid/car/hardware/CarSensorManager$CarSensorListeners;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 607
    if-eqz v1, :cond_0

    .line 608
    invoke-virtual {v1, p1}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->onSensorChanged(Landroid/car/hardware/CarSensorEvent;)V

    .line 610
    :cond_0
    return-void

    .line 606
    .end local v1    # "listeners":Landroid/car/hardware/CarSensorManager$CarSensorListeners;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method protected bridge synthetic handleEvent(Ljava/lang/Object;)V
    .locals 0

    .line 600
    check-cast p1, Landroid/car/hardware/CarSensorEvent;

    invoke-virtual {p0, p1}, Landroid/car/hardware/CarSensorManager$1;->handleEvent(Landroid/car/hardware/CarSensorEvent;)V

    return-void
.end method
