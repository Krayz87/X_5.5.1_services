.class Landroid/car/hardware/CarSensorManager$CarSensorListeners;
.super Lcom/android/car/internal/CarRatedListeners;
.source "CarSensorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/CarSensorManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarSensorListeners"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/car/internal/CarRatedListeners<",
        "Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/hardware/CarSensorManager;


# direct methods
.method constructor <init>(Landroid/car/hardware/CarSensorManager;I)V
    .locals 0
    .param p2, "rate"    # I

    .line 876
    iput-object p1, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->this$0:Landroid/car/hardware/CarSensorManager;

    .line 877
    invoke-direct {p0, p2}, Lcom/android/car/internal/CarRatedListeners;-><init>(I)V

    .line 878
    return-void
.end method


# virtual methods
.method onSensorChanged(Landroid/car/hardware/CarSensorEvent;)V
    .locals 5
    .param p1, "event"    # Landroid/car/hardware/CarSensorEvent;

    .line 882
    iget-wide v0, p1, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    .line 883
    .local v0, "updateTime":J
    iget-wide v2, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->mLastUpdateTime:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 884
    const-string v2, "CAR.L.SENSOR"

    const-string v3, "dropping old sensor data"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    return-void

    .line 887
    :cond_0
    iput-wide v0, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->mLastUpdateTime:J

    .line 889
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->this$0:Landroid/car/hardware/CarSensorManager;

    invoke-static {v2}, Landroid/car/hardware/CarSensorManager;->access$000(Landroid/car/hardware/CarSensorManager;)Landroid/util/SparseArray;

    move-result-object v2

    monitor-enter v2

    .line 890
    :try_start_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->getListeners()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 891
    .local v3, "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;>;"
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 892
    new-instance v2, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;

    invoke-direct {v2, p0, p1}, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;-><init>(Landroid/car/hardware/CarSensorManager$CarSensorListeners;Landroid/car/hardware/CarSensorEvent;)V

    invoke-interface {v3, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 898
    return-void

    .line 891
    .end local v3    # "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;>;"
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method
